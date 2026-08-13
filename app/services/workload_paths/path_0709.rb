# frozen_string_literal: true

module WorkloadPaths
  class Path0709
    INDEX = 709
    MODEL_OFFSETS = [71, 108, 19, 90, 81, 133, 151, 198, 31, 23, 195].freeze
    SALT = 25710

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
