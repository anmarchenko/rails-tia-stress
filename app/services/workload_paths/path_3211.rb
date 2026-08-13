# frozen_string_literal: true

module WorkloadPaths
  class Path3211
    INDEX = 3211
    MODEL_OFFSETS = [121, 113, 97, 119, 90, 162, 36, 59, 10, 67, 29, 20].freeze
    SALT = 93667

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
