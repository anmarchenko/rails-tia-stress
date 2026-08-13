# frozen_string_literal: true

module WorkloadPaths
  class Path6882
    INDEX = 6882
    MODEL_OFFSETS = [184, 121, 111, 81, 33, 22, 24, 159, 79, 187, 66, 12].freeze
    SALT = 12288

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
