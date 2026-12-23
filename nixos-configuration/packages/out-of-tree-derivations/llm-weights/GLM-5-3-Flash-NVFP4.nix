{ fetchFromHuggingFace }:

fetchFromHuggingFace {
  owner = "nvidia";
  model = "GLM-5.3-Flash-NVFP4";
  rev = "1d00738646cbb0c6d0a9eb403dac5f366f1473a7";

  assetsToFetch = [
    {
      asset = "chat_template.jinja";
      hash = "sha256-NNXuZrEvpkRs2uExw1K49ozYU2ng5v2hFVg4BfraOJE=";
    }
    {
      asset = "config.json";
      hash = "sha256-QdsoEQI7QLpMj4u7qIvOff83evUezRizJGmioHBk668=";
    }
    {
      asset = "generation_config.json";
      hash = "sha256-oH3jQI9XjGp8qKFkaqkaQd9V1Tk0n9oV+4thHrAH6bc=";
    }
    {
      asset = "model.safetensors.index.json";
      hash = "sha256-7DxQBVxr3YNg+GdF5/IDRAQZ+CQxDqPO2BYJqsIOgxM=";
    }
    {
      asset = "processor_config.json";
      hash = "sha256-quODdMlLCMybBUfG5k8FuVG9lzXOpXHGmI9e1VK+0+0=";
    }
    {
      asset = "tokenizer.json";
      hash = "sha256-GedzZIy05l3oZg6mNl4QrMoRLUKoVJI9+T20pvMzqC0=";
    }
    {
      asset = "tokenizer_config.json";
      hash = "sha256-mLEnFXT0Gr+JQnri3aAw2U3JR48O3FqL0kDbITxv1fw=";
    }
    {
      asset = "model-00001-of-00033.safetensors";
      hash = "sha256-uFOKVWyYnEKLNpLPCzLAm4CG56v04Pq7Pt8cN9daYG0=";
    }
    {
      asset = "model-00002-of-00033.safetensors";
      hash = "sha256-sht+LAfhp45WDNawsBpPNj20TxlELmO1X3OccvLCNnQ=";
    }
    {
      asset = "model-00003-of-00033.safetensors";
      hash = "sha256-uVlICOROVecOnZrtTPycyOQOxGoVK2c7/l1mkgqa2Uk=";
    }
    {
      asset = "model-00004-of-00033.safetensors";
      hash = "sha256-9L7S2kvZWF95/9UrovBXQtmM5ezUIal5a9ep9Pb8ERM=";
    }
    {
      asset = "model-00005-of-00033.safetensors";
      hash = "sha256-oECfin5Bm5aIjV4Rf9k87aCoWSElxD+HDpZLQkr0RO8=";
    }
    {
      asset = "model-00006-of-00033.safetensors";
      hash = "sha256-cyE9xRLLIHOpEMjeqvtZD4p/7ki86/pLBIGp60U/jpY=";
    }
    {
      asset = "model-00007-of-00033.safetensors";
      hash = "sha256-JMDCxqvC/nYl99WNDI9Hq9Itf7U42qef4Q8yKC4WlM8=";
    }
    {
      asset = "model-00008-of-00033.safetensors";
      hash = "sha256-WvwPVVbjiPCVvdLwppGG/GoiuG/vTC0AwAVYFgKIAPo=";
    }
    {
      asset = "model-00009-of-00033.safetensors";
      hash = "sha256-Rnp+wWVx8STXTfhSFkpvXTCu2cmG117ILP3SFN9/Vvo=";
    }
    {
      asset = "model-00010-of-00033.safetensors";
      hash = "sha256-56u/CuNyAbsuc0a4SsHtIAQxQsMfCx+0XNoDfVbxdOU=";
    }
    {
      asset = "model-00011-of-00033.safetensors";
      hash = "sha256-rTd4dSWGuZpqmFY89nxBCzrLlTIekf+QTJ8MmGDGhkU=";
    }
    {
      asset = "model-00012-of-00033.safetensors";
      hash = "sha256-JwtIF6jrjJ75DKpjgFSDIce6nm5qryLUVYSzL/1vlUQ=";
    }
    {
      asset = "model-00013-of-00033.safetensors";
      hash = "sha256-UxoSOVE5TDaVg2janEa9joNbdf7UxUeAkGK8avoOot8=";
    }
    {
      asset = "model-00014-of-00033.safetensors";
      hash = "sha256-12tXKiT3jsDM2eRfHhBXJ8R6absOcV2U7kzCvg2i+oE=";
    }
    {
      asset = "model-00015-of-00033.safetensors";
      hash = "sha256-oJbnDmwy3MNvikJHMZV7NIgy2QABovli79W/Na+xWtE=";
    }
    {
      asset = "model-00016-of-00033.safetensors";
      hash = "sha256-qQwMd+nT1467EhoDiEpZHtibX3SD1kpeV5R0HPIqMGw=";
    }
    {
      asset = "model-00017-of-00033.safetensors";
      hash = "sha256-96Spe+LP23OMTX1EtXoW79V8na4ZGh+IPZ99wNRosUA=";
    }
    {
      asset = "model-00018-of-00033.safetensors";
      hash = "sha256-UoxZRhmI41hK1EMzzBtEjhbbUzEVSlOZ4dLzVOVZPoo=";
    }
    {
      asset = "model-00019-of-00033.safetensors";
      hash = "sha256-wiClt3Ge2Uz84cg1amzW9uOzQx1372NJ5x81o/IPEoI=";
    }
    {
      asset = "model-00020-of-00033.safetensors";
      hash = "sha256-KpnrCJwZLv2It2y02CQPhWZ26BUYHReK0gRVsSg49f8=";
    }
    {
      asset = "model-00021-of-00033.safetensors";
      hash = "sha256-V8xmjQtorgsaUiMjQDZxKIjd0LMV61ynzfUvazHt12Q=";
    }
    {
      asset = "model-00022-of-00033.safetensors";
      hash = "sha256-2VKghpMMT1B2j9B9Xjzf5S4H6j+jg5MrxViLOqtakVY=";
    }
    {
      asset = "model-00023-of-00033.safetensors";
      hash = "sha256-l3lZo4ApWrGCMp7oOhFIJaPb+q+Hx4CLCrn56pSFatg=";
    }
    {
      asset = "model-00024-of-00033.safetensors";
      hash = "sha256-m06vRwEVo6wq795LGm2c1NJAgmc6d6KHPpd9srYncoI=";
    }
    {
      asset = "model-00025-of-00033.safetensors";
      hash = "sha256-49hvwVFe/O9fx8DySXO720xuMlAA6HUiNp6eSvN/d4o=";
    }
    {
      asset = "model-00026-of-00033.safetensors";
      hash = "sha256-hAZSSksSwucwr5Cq5u6nQpEJ/KZX2C85pk0vJnrYpAE=";
    }
    {
      asset = "model-00027-of-00033.safetensors";
      hash = "sha256-Jas+f/CI+4istz2pzY4x19DIdpEY/tngpyEYOSiu/vI=";
    }
    {
      asset = "model-00028-of-00033.safetensors";
      hash = "sha256-hIYx6uLjKVWOBuhVyPg077dkFnXkyV/ICwI3h0z7Zok=";
    }
    {
      asset = "model-00029-of-00033.safetensors";
      hash = "sha256-iVxYEQ8Q7eGOZUIURWQbmeOr8lsQHD/+68cWnDQPdd4=";
    }
    {
      asset = "model-00030-of-00033.safetensors";
      hash = "sha256-+fILODIkvfoBSVJ95wPr617EVPhuL8A5+WJ1ApBlOl8=";
    }
    {
      asset = "model-00031-of-00033.safetensors";
      hash = "sha256-iGx0F4RwB37YVu27RlO4M6/LLcAn+EFfsloaiDpAdR8=";
    }
    {
      asset = "model-00032-of-00033.safetensors";
      hash = "sha256-afQDFmhbZ4hjGtZZeIZmR1qwJ601lPVCbgV0Un8ttAs=";
    }
    {
      asset = "model-00033-of-00033.safetensors";
      hash = "sha256-lvOykbIcKY4PzHo9WuWchNFDFCNaBpINW9OdiiINwIo=";
    }
  ];
}
