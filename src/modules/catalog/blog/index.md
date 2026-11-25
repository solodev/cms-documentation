#

<link rel="stylesheet" href="/static/custom.css">

<div class="header">
  <div class="inner">
    <img src="../../../images/modules/blog/journal-text.svg" alt="Blog Icon" style="width: 80px;">
    <div>
      <h1>Blog</h1>
      <p>Share stories, insights, and ideas with beautifully structured blog content.</p>
    </div>
  </div>
  <a href="https://solodev-marketplace.s3.us-east-1.amazonaws.com/modules/blog/latest.zip" rel="noopener noreferrer" target="_blank" class="btn-blue-lg"><span><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16" width="20" height="20" fill="#fff"><path d="M2.75 14A1.75 1.75 0 0 1 1 12.25v-2.5a.75.75 0 0 1 1.5 0v2.5c0 .138.112.25.25.25h10.5a.25.25 0 0 0 .25-.25v-2.5a.75.75 0 0 1 1.5 0v2.5A1.75 1.75 0 0 1 13.25 14Z"></path><path d="M7.25 7.689V2a.75.75 0 0 1 1.5 0v5.689l1.97-1.969a.749.749 0 1 1 1.06 1.06l-3.25 3.25a.749.749 0 0 1-1.06 0L4.22 6.78a.749.749 0 1 1 1.06-1.06l1.97 1.969Z"></path></svg></span>DOWNLOAD</a>
</div>

The Solodev Blog Module makes it easy to create, organize, and publish posts on your website. Add featured images, videos, and categories to enrich your articles and keep your audience connected.

- **Create and manage blog posts with ease** – Draft, edit, and schedule content quickly through an intuitive module. Keep your publishing blog on track and ensure your readers always see fresh updates.

- **Fully customizable structure and categories** – Organize posts by category and feature them with images or video. Control how articles are displayed and make it easy for readers to discover related content.

- **Keep your audience engaged with timely content** – Share news, tutorials, and thought leadership on schedule. Deliver stories that inform, inspire, and keep your community connected.

## Prerequisites

- Have a [Solodev CMS](/quickstart).
- Have a [Website](/websites/add-website/).

!!!Note: 
We use Bootstrap 5 in our packages. You can update your code to match your own framework, styles, or preferences as needed.
!!!

## Step-by-Step Setup Guide

These steps will guide you through the process of installing the Blog Module and adding it to your page.

{% tabs %}

{% tab title="Step 1: Install the Blog Module" %}

1. Navigate to Modules
<ul style="padding-left: 50px;">
  <li>In your CMS dashboard, click <strong>Modules</strong> in the left navigation menu</li>
  <li>Click the <strong>Add Module</strong> button</li>
</ul>

2. [Add the module](/modules/add-module/)
<ul style="padding-left: 50px;">
  <li>Give your blog module a name</li>
  <li>Select the Blog Module from the Module Picker</li>
  <li>Click <span class="text-blue">Submit</span>.</li>
</ul>

<p><img src="../../../images/modules/blog/add-blog.png" alt="Add Blog" style="width: 60%;" class="border"></p>

!!!Note:
The blog module comes with pre-configured entries that you can customize by accessing the module entries.
!!!

{% endtab %}

{% tab title="Step 2: Add Blog to the index page" %}

For this tutorial, we'll create a blog folder under **www**. You can add the blog to any section you prefer.

1. Navigate to **www**
<ul style="padding-left: 50px;">
  <li>In <strong>Websites</strong>, click <strong>www</strong> in the left tree</li>
  <li>Click the <strong>+ Add</strong> button and select <strong>Add Folder</strong></li>
</ul>

2. [Add the folder](/websites/folder-overview/add-folder/)
<ul style="padding-left: 50px;">
  <li>Name your folder <code>blog</code> and give it the title <strong>Blog</strong></li>
  <li>Click <span class="text-blue">Submit</span>.</li>
</ul>

3. In the blog folder, [create a page](/websites/add-page/) called `index.stml`. Give your page a Title, and select a Template (optional).

4. In the `index.stml`, find the vertical icon rail on the left edge of the page canvas. Module is the fourth icon from the top. Drag it onto an empty region of the canvas.

<img src="../../../Images/modules/add-module-drag-and-drop.png" alt="Drag and drop modules" class="border mb-4">

5. Search and select the blog module. Click **Choose**. This will insert the blog module into the page.

<img src="../../../Images/modules/blog/blog-select-module.png" alt="Modules select modal" class="border mb-4" style="width: 85%;">

6. Click **Publish** to make the page live.

!!!warning Note:
Newer CMS versions already include a repeater file in the Blog module. If yours doesn't, complete steps 7 and 8.
!!!

7. Download [blog-repeater.tpl](blog-repeater.tpl), open it, and add your blog module's ID to the `id=""` attribute in the repeater shortcode.

8. Add the repeater to the module:
<ul style="padding-left: 50px;">
  <li>In your Module, click <strong>Modify</strong></li>
  <li>Under <strong>Websites Properties</strong>
    <ul style="padding-left: 50px;">
      <li>Click <strong>Upload Repeater Template</strong> and upload <code>blog-repeater.tpl</code></li>
    </ul>
  </li>
  <li>Click <span class="text-blue">Submit</span></li>
</ul>

{% endtab %}

{% tab title="Step 3: Add Blog to the detail page" %}

1. In the blog folder, [create a page](/websites/add-page/) called `detail.stml`. Give your page a Title, and select a Template (optional).

2. In the `detail.stml`, find the vertical icon rail on the left edge of the page canvas. Module is the fourth icon from the top. Drag it onto an empty region of the canvas.

<img src="../../../Images/modules/add-module-drag-and-drop.png" alt="Drag and drop modules" class="border mb-4">

3. Search and select the blog module. Click **Choose**. This will insert the blog module into the page.

<img src="../../../Images/modules/blog/blog-select-module.png" alt="Modules select modal" class="border mb-4" style="width: 85%;">

4. Click **Publish** to make the page live.

!!!warning Note:
Newer CMS versions already include a detail file in the Blog module. If yours does, skip to step 7.
!!!

5. Download the [blog-detail.tpl](/modules/catalog/blog/blog-detail.tpl) file.

6. Add the detail to the module:
<ul style="padding-left: 50px;">
  <li>In your Module, click <strong>Modify</strong></li>
  <li>Under <strong>Websites Properties</strong>
    <ul style="padding-left: 50px;">
      <li>Click <strong>Upload Display Template</strong> and upload the detail.tpl</li>
    </ul>
  </li>
  <li>Click <span class="text-blue">Submit</span></li>
</ul>

7. Map your Module to your page:
<ul style="padding-left: 50px;">
  <li>In your Module, click <strong>Modify</strong></li>
  <li>Under <strong>Websites Properties</strong>
    <ul style="padding-left: 50px;">
      <li>On <strong>Detail Page Template</strong>, select the .stml file for your detail page</li>
      <li>Under <strong>Detail Folder Location</strong>, select the folder where your detail file is located</li>
    </ul>
  </li>
  <li>Click <span class="text-blue">Submit</span></li>
</ul>

{% endtab %}

{% endtabs %}

## Support

Support for Blog Module is handled directly through Solodev's global help desk. For more information regarding support queries, go to [www.solodev.com](https://www.solodev.com/).

!!!Note:
To learn more about shortcodes and how they work, visit our [shortcodes](/shortcodes) documentation.
!!!