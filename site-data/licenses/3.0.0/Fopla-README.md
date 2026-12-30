# Fopla

Fopla is ForgePlay's graphics translation layer. It turns the DirectX and OpenGL
commands of Windows programs into Metal.

Copyright (C) 2026 Facta-Leopard. All rights reserved.

Fopla is not open source and is not covered by the GPL. The
[Fopla License 1.0](LICENSE.txt) applies ([Korean, the operative text](LICENSE.ko.txt)).
The license and the address for requests are also at
https://github.com/Facta-Leopard/Fopla

Playing games with ForgePlay needs no permission. Putting Fopla into another program or
distributing it separately needs written permission first. That rule is there to stop
wholesale copying without permission; there is no particular intention of turning requests
down. Please ask before you use it.

ForgePlay로 게임을 하는 데에는 허락이 필요 없습니다. 포플라를 다른 프로그램에 넣거나 따로
배포하려면 먼저 글로 된 허락을 받아야 합니다. 허락 없이 통째로 베껴 가는 일을 막으려고 정한
것이며, 요청을 딱히 거절할 생각은 없습니다. 쓰기 전에 먼저 알려 주세요.

## Files

The files in the app's folder `ForgePlayTestRenderer/wine` and the source code,
shaders and documentation from which they are made, except for the third-party
material named below:

- `x86_64-unix`: forgeplaytest.so, forgeplay-shaderconverter
- `x86_64-windows`: d3d9.dll, d3d10core.dll, d3d11.dll, d3d12.dll, d3d12core.dll,
  dxgi.dll, opengl32.dll, _nvngx.dll, nvngx.dll, nvapi64.dll, nvapi.dll
- `i386-windows`: d3d9.dll, d3d10core.dll, d3d11.dll, dxgi.dll, opengl32.dll

These are Fopla's own files. Some have the names that games look for; they are not
Microsoft's or NVIDIA's files.

## Relationship to the GPL parts of ForgePlay

Fopla is a separate component, written independently of ForgePlay Game Mode and
ForgePlay Frame Generation. Fopla is licensed under the Fopla License 1.0, not
under the GPL.

Additional permission under GNU GPL version 3 section 7: for the GPL-3.0-only parts
of ForgePlay in which Facta-Leopard holds the copyright, Facta-Leopard permits
everyone to combine them with Fopla and to convey the result. The Corresponding
Source of such a combination does not have to include the source of Fopla. This
permission does not extend to code that comes from Wine or to the work of other
copyright holders; those parts keep their own licenses.

포플라(Fopla)는 ForgePlay의 게임 모드, 프레임 생성과 따로 만든 별도 구성요소입니다.
포플라에는 GPL이 아니라 포플라 이용허락서 1.0이 적용됩니다.

추가 허락(GPL 3.0 제7조): Facta-Leopard는 자기가 저작권을 가진 ForgePlay의 GPL 부분을
누구나 포플라와 결합해 배포하는 것을 허락합니다. 이때 포플라의 소스를 함께 줄 의무는
없습니다. 이 허락은 Wine에서 온 코드와 다른 사람의 저작물에는 미치지 않으며, 그 부분은
각자의 라이선스를 따릅니다.

## Third-party material inside Fopla

The following material keeps its own license. The complete texts are in `ThirdParty/`.

- DirectX Shader Compiler and LLVM, Copyright (c) Microsoft Corporation and
  University of Illinois at Urbana-Champaign: linked into forgeplay-shaderconverter.
  University of Illinois/NCSA Open Source License and the licenses listed with it:
  `DirectXShaderCompiler-LICENSE.txt`, `DirectXShaderCompiler-ThirdPartyNotices.txt`
- DirectX-Headers, Copyright (c) Microsoft Corporation: interface declarations.
  MIT: `DirectX-Headers-LICENSE.txt`
- OpenGL Registry, Copyright (c) 2013-2018 The Khronos Group Inc.: function
  declarations and constants. MIT-style: `OpenGL-Registry-LICENSE.txt`
- MinGW-w64 runtime, Copyright (c) 2009-2013 by the mingw-w64 project: linked into the
  Windows files. Zope Public License 2.1 and the licenses listed with it:
  `MinGW-w64-runtime-LICENSE.txt`
- winpthreads, Copyright (c) 2011 mingw-w64 project, parts (C) 2010 Lockless Inc.:
  linked into the Windows files. MIT and BSD: `winpthreads-LICENSE.txt`
- NVAPI declarations, Copyright (c) 2019-2026 NVIDIA CORPORATION & AFFILIATES.
  MIT: `NVAPI-LICENSE.txt`
- AMD AGS shader interface, Copyright (c) 2025 Advanced Micro Devices, Inc.
  MIT: `AMD-AGS-LICENSE.txt`

Beside Fopla's files in `x86_64-unix` lies libmetalirconverter.dylib, the library of
Apple's Metal Shader Converter 4.0.3, Copyright (c) Apple Inc. It is not part of Fopla
and is unmodified; forgeplay-shaderconverter loads it to convert shaders. Apple's
Software License Agreement for Metal Shader Converter applies:
`Metal-Shader-Converter-LICENSE.txt`. Apple's notices for the third-party parts in it:
`Metal-Shader-Converter-ACKNOWLEDGEMENTS.txt`. SHA-256 of the library:
`a41296b0da21704678511a6e7fdf8aeae1cb732391eaa001e7433cfebee79f8a`

The 64-bit Windows files contain parts of the GCC runtime libraries under the GCC
Runtime Library Exception, the 32-bit ones parts of LLVM's runtime libraries under
Apache-2.0 with the LLVM exception. Both permit this use without further notices.

DirectX is a trademark of Microsoft, NVIDIA and NVAPI are trademarks of NVIDIA, AMD is
a trademark of Advanced Micro Devices, OpenGL is a trademark of Hewlett Packard
Enterprise, and Metal is a trademark of Apple. No affiliation or endorsement is implied.
