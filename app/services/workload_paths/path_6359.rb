# frozen_string_literal: true

module WorkloadPaths
  class Path6359
    INDEX = 6359
    MODEL_OFFSETS = [31, 10, 69, 17, 132, 188, 176, 158, 38, 18, 109].freeze
    SALT = 46411
    SHIFT = 1
    WINDOW = 2
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6359-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
