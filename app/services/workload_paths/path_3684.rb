# frozen_string_literal: true

module WorkloadPaths
  class Path3684
    INDEX = 3684
    MODEL_OFFSETS = [190, 70, 85, 161, 83, 63, 176, 151, 105].freeze
    SALT = 98990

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
