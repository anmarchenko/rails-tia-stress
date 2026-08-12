# frozen_string_literal: true

module WorkloadPaths
  class Path6512
    INDEX = 6512
    MODEL_OFFSETS = [105, 150, 0, 129, 111, 87, 193, 149, 55, 25, 36, 109].freeze
    SALT = 20214
    SHIFT = 3
    WINDOW = 4
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6512-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
