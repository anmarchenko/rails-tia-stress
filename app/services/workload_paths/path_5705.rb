# frozen_string_literal: true

module WorkloadPaths
  class Path5705
    INDEX = 5705
    MODEL_OFFSETS = [37, 144, 169, 120, 5, 104, 65, 29, 17, 56].freeze
    SALT = 26996
    SHIFT = 17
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5705-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
