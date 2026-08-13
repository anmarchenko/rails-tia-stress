# frozen_string_literal: true

module WorkloadPaths
  class Path6294
    INDEX = 6294
    MODEL_OFFSETS = [2, 162, 128, 164, 32, 55, 10, 93, 72, 92, 145, 47].freeze
    SALT = 69094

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
