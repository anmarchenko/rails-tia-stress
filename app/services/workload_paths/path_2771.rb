# frozen_string_literal: true

module WorkloadPaths
  class Path2771
    INDEX = 2771
    MODEL_OFFSETS = [191, 141, 170, 151, 1, 73, 156, 197, 57, 67, 43].freeze
    SALT = 76050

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
