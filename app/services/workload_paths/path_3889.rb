# frozen_string_literal: true

module WorkloadPaths
  class Path3889
    INDEX = 3889
    MODEL_OFFSETS = [88, 89, 131, 120, 192, 76, 46, 162, 187, 61, 152, 126].freeze
    SALT = 19498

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
