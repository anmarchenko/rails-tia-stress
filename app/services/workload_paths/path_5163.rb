# frozen_string_literal: true

module WorkloadPaths
  class Path5163
    INDEX = 5163
    MODEL_OFFSETS = [199, 125, 128, 191, 133, 162, 18, 43, 96, 167, 174].freeze
    SALT = 88276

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
