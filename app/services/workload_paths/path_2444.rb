# frozen_string_literal: true

module WorkloadPaths
  class Path2444
    INDEX = 2444
    MODEL_OFFSETS = [49, 81, 104, 176, 70, 46, 13, 132, 145, 43, 143, 117].freeze
    SALT = 46930
    SHIFT = 22
    WINDOW = 3
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2444-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
