# frozen_string_literal: true

module WorkloadPaths
  class Path4141
    INDEX = 4141
    MODEL_OFFSETS = [112, 140, 178, 106, 7, 29, 196, 138, 185, 193].freeze
    SALT = 83533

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
