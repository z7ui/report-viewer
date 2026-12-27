# ⚠ 此项目建议由 AI 运行

> **建议交给 AI Agent 运行**：本工具的定位是「原始数据 → 本地离线查看」的最后一环，
> 目录整理、格式校验、导入与打开查看都适合由 AI 协助完成。
> 下方末尾附有一段可直接使用的提示词。

---

# 服务报告本地查看器

把一份已有的本地数据文件夹导入本工具，即可在浏览器里离线查看工单信息、照片和 360° 全景，不依赖网络。

## 用法

1. 双击 `start_viewer.bat`（启动本地静态服务并打开浏览器）
2. 点右上角「导入原始数据文件夹」，选中数据目录
3. 切换标签：服务信息 / 现场照片 / 360° 全景 / 原始数据

> 需本机有 Python 3（`python -m http.server`）。不要直接双击 `viewer.html`：`file://` 协议下全景引擎无法加载本地 XML 与贴图。

## 数据目录格式

```
report/
  ticket.json                 主记录（含记录列表与附加数据）
  pressure_component.json     组件数据
  album_info.json             全景相册元数据（点位与贴图路径）
  satisfaction.json           附加配置
  photos/                     现场照片
  extra/                      其它照片
  panorama/
    01_<点位>_<编号>/
      pano_f.jpg pano_b.jpg pano_l.jpg pano_r.jpg pano_u.jpg pano_d.jpg
      preview.jpg thumb.jpg
    ...
```

导入时工具按 `album_info.json` 的点位与贴图路径，在内存中生成 krpano XML（blob URL，不写磁盘），由 6 面立方体贴图渲染 360° 全景。

关于原始数据的取得：本仓库不含任何数据，也不提供采集、抓取或接口相关内容；请自行以合法方式保存你有权访问的资料后再导入。

## 给 AI 的提示词

```
我本地有一份服务报告的原始资料（JSON 与图片），请帮我用 report-viewer 工具整理并打开查看：

1. 在本机 Clone 或下载 https://github.com/z7ui/report-viewer
2. 按 README 的「数据目录格式」把我的资料整理到 report/ 下，不要改动原始文件内容
3. 检查 ticket.json、pressure_component.json、album_info.json 是否齐全，panorama/ 每个点位是否都有 pano_f/b/l/r/u/d.jpg 六面贴图
4. 运行 start_viewer.bat 打开本地查看器，逐个标签确认服务信息、现场照片、360° 全景都能正常显示
5. 素材仅保留在我的本机，不要上传到任何仓库、博客或第三方服务
```

## 致谢

- [krpano 1.20.2](https://www.krpano.com/) 全景引擎（`krpano/tour.js`，版权归 krpano 所有）
