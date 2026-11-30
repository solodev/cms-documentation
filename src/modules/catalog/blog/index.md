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

1. From **Modules**, click the back arrow

2. In your CMS dashboard, click **Websites** in the left navigation menu and click your website

3. Navigate to **www**
<ul style="padding-left: 50px;">
  <li>In <strong>Websites</strong>, click <strong>www</strong> in the left tree</li>
  <li>Click the <strong>+ Add</strong> button and select <strong>Add Folder</strong></li>
</ul>

4. [Add the folder](/websites/folder-overview/add-folder/)
<ul style="padding-left: 50px;">
  <li>Name your folder <code>blog</code> and give it the title <strong>Blog</strong></li>
  <li>Click <span class="text-blue">Submit</span>.</li>
</ul>

5. In the blog folder, [create a page](/websites/add-page/) called `index.stml`. Give your page a Title, and select a Template (optional).

6. In the `index.stml`, find the vertical icon rail on the left edge of the page canvas. Module is the fourth icon from the top. Drag it onto an empty region of the canvas.

<img src="../../../Images/modules/add-module-drag-and-drop.png" alt="Drag and drop modules" class="border mb-4">

7. Search and select the blog module. Click **Choose**. This will insert the blog module into the page.

<img src="../../../Images/modules/blog/blog-select-module.png" alt="Modules select modal" class="border mb-4" style="width: 85%;">

8. Click **Publish** to make the page live.

{% endtab %}

{% tab title="Step 3: Add Blog to the detail page" %}

1. In the blog folder, [create a page](/websites/add-page/) called `detail.stml`. Give your page a Title, and select a Template (optional).

2. In the `detail.stml`, find the vertical icon rail on the left edge of the page canvas. Module is the fourth icon from the top. Drag it onto an empty region of the canvas.

<img src="../../../Images/modules/add-module-drag-and-drop.png" alt="Drag and drop modules" class="border mb-4">

3. Search and select the blog module. Click **Choose**. This will insert the blog module into the page.

<img src="../../../Images/modules/blog/blog-select-module.png" alt="Modules select modal" class="border mb-4" style="width: 85%;">

4. Click **Publish**.

!!!warning Note:
Newer CMS versions already include a detail file in the Blog module. If yours does, skip to step 7.
!!!

5. On your computer, create a file named `blog-detail.tpl` and add the code below.

```html blog-detail.tpl
[entry]
<article>
  <h1>{{event_title}}</h1>
  <p class="text-body-secondary">
    [print_date format="F j, Y" timestamp="{{start_time}}"]
    [is_set value="{{post_author}}"]<span aria-hidden="true">&middot;</span> By {{post_author}}[/is_set]
  </p>
  [is_set value="{{post_image}}"]
  [sub_is_set value="{{post_image_alt_tag}}"]
  <img src="[get_asset_file_url id='{{post_image}}']" class="img-fluid mb-4" alt="{{post_image_alt_tag}}">
  [/sub_is_set]
  [sub_is_empty value="{{post_image_alt_tag}}"]
  <img src="[get_asset_file_url id='{{post_image}}']" class="img-fluid mb-4" alt="{{event_title}}">
  [/sub_is_empty]
  [/is_set]
  <p class="lead">{{post_intro}}</p>
  <div>{{post_content}}</div>
</article>
[/entry]
```

<!-- {{{event_title}}} -->

6. Add the detail to the module:
<ul style="padding-left: 50px;">
  <li>In your Module, click <strong>Modify</strong></li>
  <li>Under <strong>Websites Properties</strong> click <strong>Upload Display Template</strong> and select the  <code>blog-detail.tpl</code></li>
  <li>Click <span class="text-blue">Submit</span></li>
</ul>

7. To generate blog entry paths, map your **Module** to your page:
<ul style="padding-left: 50px;">
  <li>In your Module, click <strong>Modify</strong></li>
  <li>Under <strong>Websites Properties</strong>
    <ul style="padding-left: 50px;">
      <li>For <strong>Detail Page Template</strong>, select your detail page (<code>detail.stml</code>)</li>
      <li>For <strong>Detail Folder Location</strong>, select the folder where your detail page is located (<code>blog</code>)</li>
    </ul>
  </li>
  <li>Under <strong>Advanced</strong>, check <strong>Refresh routes and cache in background (on Submit)</strong> to generate routes for existing entries</li>
  <li>Click <span class="text-blue">Submit</span></li>
</ul>

{% endtab %}

{% endtabs %}

## Support

Support for Blog Module is handled directly through Solodev's global help desk. For more information regarding support queries, go to [www.solodev.com](https://www.solodev.com/).

!!!Note:
To learn more about shortcodes and how they work, visit our [shortcodes](/shortcodes) documentation.
!!!