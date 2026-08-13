# frozen_string_literal: true

module WorkloadPaths
  class Path6205
    INDEX = 6205
    MODEL_OFFSETS = [1, 4, 184, 147, 99, 87, 58, 47, 155, 48, 24].freeze
    SALT = 81206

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
