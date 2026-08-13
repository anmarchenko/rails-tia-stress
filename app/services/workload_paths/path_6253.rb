# frozen_string_literal: true

module WorkloadPaths
  class Path6253
    INDEX = 6253
    MODEL_OFFSETS = [77, 96, 52, 14, 86, 67, 109, 54, 107, 68, 145, 194].freeze
    SALT = 52933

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
