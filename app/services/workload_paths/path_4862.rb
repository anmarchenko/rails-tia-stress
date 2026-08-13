# frozen_string_literal: true

module WorkloadPaths
  class Path4862
    INDEX = 4862
    MODEL_OFFSETS = [62, 119, 64, 172, 95, 131, 74, 61, 154, 31, 130].freeze
    SALT = 59422

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
