# frozen_string_literal: true

module WorkloadPaths
  class Path6445
    INDEX = 6445
    MODEL_OFFSETS = [44, 174, 144, 55, 176, 33].freeze
    SALT = 58115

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
