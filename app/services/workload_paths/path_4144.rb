# frozen_string_literal: true

module WorkloadPaths
  class Path4144
    INDEX = 4144
    MODEL_OFFSETS = [181, 35, 82, 40, 154, 106, 143, 24, 19].freeze
    SALT = 25054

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
