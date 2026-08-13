# frozen_string_literal: true

module WorkloadPaths
  class Path6410
    INDEX = 6410
    MODEL_OFFSETS = [9, 18, 83, 76, 184, 0, 85, 98, 135, 22].freeze
    SALT = 91862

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
