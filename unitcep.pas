unit unitCep;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls,
  fphttpclient, fpjson, jsonparser, openssl, opensslsockets;

type

  { TForm1 }

  TForm1 = class(TForm)
    btnBuscar: TButton;
    edtBairro: TEdit;
    edtCidade: TEdit;
    edtLogradouro: TEdit;
    edtCEP: TEdit;
    gbResultado: TGroupBox;
    lblCidade: TLabel;
    lblBairro: TLabel;
    lblRua: TLabel;
    lblCEP: TLabel;
    procedure btnBuscarClick(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.btnBuscarClick(Sender: TObject);
var
  Client: TFPHTTPClient;    // O "Navegador" que faz a requisição
  Resposta: String;         // O texto cru (JSON) que volta da API
  DadosJson: TJSONData;     // O objeto para manipular o JSON
  Url: String;
begin
  // 1. Validação Básica de Entrada
  if Length(Trim(edtCEP.Text)) <> 8 then
  begin
    ShowMessage('O CEP deve conter exatamente 8 números (sem traço).');
    edtCEP.SetFocus;
    Exit;
  end;

  // Configurando a URL da API pública ViaCEP
  Url := 'https://viacep.com.br/ws/' + Trim(edtCEP.Text) + '/json/';

  // 2. Instanciando o Cliente HTTP
  Client := TFPHTTPClient.Create(nil);
  try
    try
      // Tenta fazer o GET
      Resposta := Client.Get(Url);

      // 3. Parse do JSON (Transforma texto em objeto)
      DadosJson := GetJSON(Resposta);

      try
        // Verifica se o CEP não existe (A API retorna {"erro": true})
        if DadosJson.FindPath('erro') <> nil then
        begin
          ShowMessage('CEP não encontrado na base de dados!');
          Exit;
        end;

        // 4. Preenchendo os campos na tela (Mapping)
        // GetPath busca a chave no JSON e AsString converte para texto
        edtLogradouro.Text := DadosJson.GetPath('logradouro').AsString;
        edtBairro.Text     := DadosJson.GetPath('bairro').AsString;
        edtCidade.Text     := DadosJson.GetPath('localidade').AsString + ' - ' +
                              DadosJson.GetPath('uf').AsString;

      finally
        // IMPORTANTE: Em Pascal, limpamos a memória do JSON manualmente
        DadosJson.Free;
      end;

    except
      on E: Exception do
        ShowMessage('Erro ao buscar CEP: ' + E.Message);
    end;
  finally
    // IMPORTANTE: O bloco 'finally' garante que o Client será destruído
    // mesmo se a internet cair ou der erro, evitando vazamento de memória.
    Client.Free;
  end;
end;

end.

