Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440149;
	b=UQqBYNVnSZc9NJWe3ryJXtHLx6Va0p48GdcSbzOncwNMsi/UCP6nwxIZ7i6EzpnQ5rg8
	 mWYskBFavJiEeofym+z2vsYpX2HkMOLCL5ANJDzVxESJKAcdiut/X2EvXXeTdLdUu+m79
	 YjLN5UOShbyZ47/apHhur/3gmdmPZ8pJqP4APEAIYJvvngjB9F4jLIaaLOsR3Of56lr+F
	 SjKc333U8QypYAZpDQOX6uuOg+mUm3l3DGtBPJ8RTdGpNI7K7Y1ENBnkqQCe/nma0G9rO
	 edUFFtpMtx8Uqu33x7/AKksjhBQ25eSUFeO8yMD/OkD7lqJ8lRDAjr1quvED6PNnRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440149;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Lk0fQYMT+t4xA6VhmygtMIhp/g9Hsw6H4+OeZ1NPx5s=;
	b=Rn4bPL+2GEpgaFq4D+G95K13EUY5qiV4sN13vdubpqaD5S46OvOqOK4Bvpn15ioJFNRp
	 i7LLGS5gkAuqB2Rwke+hzikCbQfsX4y8MDtW7DCzbs2/M8/PNhfoWDgq0cLVkm4iqZnBa
	 iXCtjyfXig+lMz7GO86cURmvVxafOqd9nA6flcKZWgBitYQI57IZvPbG0a6yagyC8dLuE
	 d0BFJp9uDXqq2VPehbGbtA3zd5i/M/ZQBTQ1/Ur36N8ooYuNlTelLdEXX2N++WJLtX45J
	 Anc0dxjP/dTGBoJFDTajjDFyLEpCHUbMHVX99JyKTxSnrEMv/xhy2pM/oLRrrAs9TMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=duiJWcxJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5279606A322;
	Wed, 16 Dec 2026 16:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5279606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=duiJWcxJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7544D1A1AE3;
	Wed, 16 Dec 2026 16:55:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48DF360887;
	Wed, 16 Dec 2026 16:55:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4BF5103C1CC6;
	Wed, 16 Dec 2026 17:55:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797440142; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Lk0fQYMT+t4xA6VhmygtMIhp/g9Hsw6H4+OeZ1NPx5s=;
	b=duiJWcxJLvsn9sByPyWjls56vTZFhdijN/B8JgbQKAyiB2Ay/TFEd1t6PzwsL/DFx8fyAl
	IIHDD9oVyAb5rsBu9x3fS/b/W0BQI+aWfwMKtmtchELDClsGWQDV/skmcVhWKsAhf8fzFA
	dTxlMfemyL6Z+Y29OF+mIi67INcRnOSgVNXGr6lad3M+ExI3C410w5FQpsHzX+UBxqg72v
	PiDDY8KJCEagoMRnd3bsb/6KfcSnomMV3wpob04sn3D+T8kcBYfVdaj9nfiQHVLg5UF03w
	k9f+Gm4CevLA5v5eilbSul7maTig5rnwrScPtxHrUdJfsWnGl7Rs6nICS/T7vQ==
Date: Wed, 16 Dec 2026 17:55:33 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: David Gibson <david@gibson.dropbear.id.au>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>, Frank Li <Frank.Li@nxp.com>, David
 Lechner <dlechner@baylibre.com>, Ayush Singh <ayush@beagleboard.org>, Geert
 Uytterhoeven <geert@linux-m68k.org>, devicetree-compiler@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree-spec@vger.kernel.org, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray
 <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v4 06/22] dtc: Skip possible FDT_NOP before the root
 node and before FDT_END tag
Message-ID: <20261216175533.661a1b99@bootlin.com>
In-Reply-To: <ayDYtQFfs3CGWVs5@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
	<20261126112239.636284-7-herve.codina@bootlin.com>
	<ayDYtQFfs3CGWVs5@gractus.seuss>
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

Hi David,

On Tue, 15 Dec 2026 17:05:42 +1100
David Gibson <david@gibson.dropbear.id.au> wrote:

...

> > @@ -597,6 +597,11 @@ dtc_tests () {
> >      tree1_tests_rw dtc_tree1.test.dtb
> >      run_test dtbs_equal_ordered dtc_tree1.test.dtb test_tree1.dtb
> >  
> > +    # Check that FDT_NOP are well skipped and not present in the generated dtb  
> 
> Nit: either s/well/correctly/ or drop it entirely, "well skipped"
> reads strangely in English.

"well" will be dropped in the next iteration.

Best regards,
Hervé
