---
layout: post
title: "ifconfig.me"
date: 2013-06-04 22:10
comments: false
categories: networking
---

I recently was shown a pretty handy website that is useful for determining your public IP address, even if you are on the command line. The URL to hit is [ifconfig.me](http://ifconfig.me/ "Ifconfig.me").
Just hit the URL with [curl](http://curl.haxx.se/) or some other URL tool and you'll get back your publicly routeable IP address in dotted decimal notation, no HTML to wade through.

    $ curl ifconfig.me
    123.123.123.123     #your public IP shows up here. Sorry to whoever owns 123.123.123.123

More of the ifconfig.me command line interface can be found on their website.
Thanks to [Patrick Mosca](http://patrickmosca.com/) for the tip.
