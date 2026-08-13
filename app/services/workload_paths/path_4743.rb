# frozen_string_literal: true

module WorkloadPaths
  class Path4743
    INDEX = 4743
    MODEL_OFFSETS = [39, 192, 29, 84, 88, 139, 42, 110, 14, 142, 4].freeze
    SALT = 18176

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
