# frozen_string_literal: true

module WorkloadPaths
  class Path4912
    INDEX = 4912
    MODEL_OFFSETS = [111, 21, 91, 150, 187, 133, 67, 7, 43, 70].freeze
    SALT = 29778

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
