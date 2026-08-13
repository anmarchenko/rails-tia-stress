# frozen_string_literal: true

module WorkloadPaths
  class Path3514
    INDEX = 3514
    MODEL_OFFSETS = [106, 29, 9, 113, 53, 103, 86, 153, 136, 41, 131, 164].freeze
    SALT = 34078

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
