# frozen_string_literal: true

module WorkloadPaths
  class Path4811
    INDEX = 4811
    MODEL_OFFSETS = [10, 18, 131, 11, 102, 171, 120, 119, 0, 196, 114].freeze
    SALT = 51944
    SHIFT = 17
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4811-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
