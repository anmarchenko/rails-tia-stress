# frozen_string_literal: true

module WorkloadPaths
  class Path0620
    INDEX = 620
    MODEL_OFFSETS = [107, 126, 54, 138, 19, 195, 31, 46, 61, 198, 169].freeze
    SALT = 81032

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
