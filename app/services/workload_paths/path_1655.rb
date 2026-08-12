# frozen_string_literal: true

module WorkloadPaths
  class Path1655
    INDEX = 1655
    MODEL_OFFSETS = [41, 105, 196, 82, 175, 160, 28, 54, 84, 152, 123, 58].freeze
    SALT = 46563
    SHIFT = 23
    WINDOW = 5
    CHUNK = 4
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
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1655-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
