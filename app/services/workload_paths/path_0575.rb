# frozen_string_literal: true

module WorkloadPaths
  class Path0575
    INDEX = 575
    MODEL_OFFSETS = [167, 25, 99, 174, 181, 86, 17, 81, 30, 42, 165, 122].freeze
    SALT = 34088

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
