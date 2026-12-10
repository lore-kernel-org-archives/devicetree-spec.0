Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932595;
	b=JDekb5FLSz/tFwEcRWbERrWCUad8pokkAk+UdUQyrYkQePMllFvsSvNQO6E8XhJi+4HT
	 N4tL7/YnATHI/B7IzxpnddawuVPhGhylUFe4enRoa6zYp6iHAQLEHsaUXi0CAMjXZMNzN
	 mLIJqqrPIJBMZrt/UpSE/HiRc1Z7LOUMLBcQYxSP7UBE9xhUIxPyhqGFj63rr5mK7una8
	 iRybiDqTHUMy66/yyevxyWXlS9Q4bzAhc21RnKVf69I/Cyyjkdfd+fGf2k9cmEVY7hOX0
	 1E7vmAKDpIaovnNSw+mirGy90YegoqpK6Z0xBnyoTDZEK3vofF8K6fZCAjaWf5EWyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932595;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=bDsAYZCMYn6FzosmGgWZ2P27Ehf1bZuX70Cr66hsQeI=;
	b=olsWRTpStmEZeaYRwM+v6+bj+plcM2zOUnoKS9lnkPNxOzMGazItm4IvGeg50Zn4CJlN
	 XO/qJ1EeQTelgi/1aV/crJVtYSAubHVHp+QdYUu6s7+jgLw+wrnhF00yvSGTJ8N3dhvSy
	 3G8zcv0/kZeYmjkZx5vPWGaAnqKbJ+rdbmsy4zs2e0LNJmvYBJirVezB08gFXkCGjtqMe
	 loGzYJPcjeKfHF3jGjhmLRb/UTvCJTwS9/bmh1ZLaM6TC5QBpo45tacq7C9BZr5LMd+4n
	 DF+z/j/BlEwGUO+kuVAuIsHZwYBIoqCH0DFUHM7TQYv1KGBFwFTqZlzfIszlYlLWTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DXAcsYs2;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5894B606A31D
	for <devicetree-spec@vger.kernel.org>; Thu, 10 Dec 2026 19:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5894B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DXAcsYs2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EF32FC026FF;
	Thu, 10 Dec 2026 19:56:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 527E460861;
	Thu, 10 Dec 2026 19:56:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 54FE011ED06AC;
	Thu, 10 Dec 2026 20:56:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796932587; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bDsAYZCMYn6FzosmGgWZ2P27Ehf1bZuX70Cr66hsQeI=;
	b=DXAcsYs2ALff979lZAYReyYWNjeecwjiXCnf1VrdyiIO3iZqCIxbfpUJaG0WVybhOEH14c
	z3X9K+22MDOff7/UREp5ylSPH1UUF48N6g672k1UMvPlfJPYhIZOtZt2Dw87lLogmUDRbL
	oM05d6D5j4iTDdAO1rjA76j2E57EniPvxJgSqBjUy2Kl8GNLhwGEQAZcN5p8Fg5lr1+cxs
	c2eTlnnlVHwCalfflyi0+jZq1dMzxJ+dW329w7D1IbU5oXtnSC8+2BNWAQOykjtHcj71zr
	ISI6SD5CjEFFT86JesA1CzBWuuX8dH4hk5S+VLGaFGI3ApwMBWkEhyeFqc2a+Q==
Date: Thu, 10 Dec 2026 20:56:17 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: David Gibson <david@gibson.dropbear.id.au>, Riccardo Mereu
 <r.mereu.kernel@arduino.cc>, Srinivas Kandagatla <srini@kernel.org>, Loic
 Poulain <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>,
 Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray
 <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org,
 devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon
 device-trees
Message-ID: <20261210205617.0214da7e@bootlin.com>
In-Reply-To: <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
	<20261210164033.645863-1-r.mereu.kernel@arduino.cc>
	<20261210183801.247a46d1@bootlin.com>
	<179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: devicetree-spec@vger.kernel.org
List-Id: <devicetree-spec.vger.kernel.org>
List-Post: <mailto:devicetree-spec@vger.kernel.org>
List-Help: <mailto:devicetree-spec+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-spec+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-spec+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-spec+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Kieran,

On Thu, 10 Dec 2026 18:35:23 +0000
Kieran Bingham <kieran.bingham@ideasonboard.com> wrote:

> Hi All,
> 
> Quoting Herve Codina (2026-12-10 17:38:01)
> > Hi Riccardo, Kieran, David,
> > 
> > +To Kieran
> > 
> > On Thu, 10 Dec 2026 17:40:31 +0100
> > Riccardo Mereu <r.mereu.kernel@arduino.cc> wrote:
> >   
> > > Hi Herve, all,
> > > 
> > > A data point from a user of this series.
> > > 
> > > We use addons for camera modules on two Arduino boards, the UNO Q
> > > (QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
> > > that adds its camera connectors to the stock mainline dtb and exports
> > > the same symbols for every connector: connector, conn_i2c, conn_csi,
> > > conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
> > > IMX577, IMX296, OV9281) then applies to any connector of either board
> > > with fdtaddon -t /<connector>. This works on both boards.  
> > 
> > Realy nice!
> > 
> > Kieran, "The future" you said when talking about addons at ELCE.  
> 
> This is the future I want :-)
> 
> 
> > Hum, even if the "future" is not fully completed, it has started :)  
> 
> We're on our way!
> 
> Well - I guess I should share what I have worked on too.
> 
>  - https://git.ideasonboard.com/camera/dt-overlays/pulls/25
> 
> I got stuck for a while with things not compiling, but that pr now has a
> compiling dt-addon for the imx708, but I haven't got as far as testing
> on hardware or applying yet.

Be careful, "FATAL ERROR: generation of symbols not supported without a root node"
is related to the fact you compile your dtsa with -@ option.

You don't need the -@ option when you compile your dtsa (nor you dts).

The -@ option allows to add the __symbols__ node used in overlay context.
No overlay, no -@. New keywords /export/ and /import/ replace overlays
mechanism that need a __symbols__ node and so a root node as a parent of
this __symbols__ node.

With -@ and so __symbols__ node, you export all possible symbols with a
global visibility.

With /export/ you export only the set of symbols you want to export at a given
node. On the addon side, you import (/import/) what your really need.

Remove your unneeded root node from your dtsa and remove the -@ option
(probably set in DTC_FLAGS when you call dtc).

Best regards,
Hervé

> 
> I was going to try to integrate more module examples and try out on a
> combination of boards.
> 
> Looks like Riccardo has beaten me to doing the UnoQ ones!
> 
> But that's very interesting. I have an UnoQ in my board farm so I can
> test and support on there too.
> 
> Riccardo, I'd love to see your work in progress and build with you
> instead of in parallel!
> 
> Is it public ?
> 
> --
> Kieran
> 
> 
> 
> >   
> > > 
> > > The one piece missing was carrying /export/ symbols through
> > > fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
> > > so the exports of the connectors overlay never reached the merged
> > > tree. I added that on top of RFC v2 (2 commits, with a test that runs
> > > fdtoverlay and then fdtaddon):
> > > 
> > >   https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e4409157b08d883
> > > 
> > > I know v3 will change the implementation a lot; I'm happy to port this
> > > on top of it and to test v3 on these boards.  
> > 
> > Yes indeed, I am working on the v3.
> > 
> > Once done and sent, I will be happy to help you in rebasing your modifications
> > on top of the v3 if you need it.
> > 
> > Thanks a lot for this feedback and your tests with cameras.
> > 
> > David, I think Riccardo's use case makes sense in overlays and will be 
> > probably a must have feature when support for addon is available in libfd/dtc.
> > 
> > Best regards,
> > Hervé  



-- 
Hervé Codina, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
