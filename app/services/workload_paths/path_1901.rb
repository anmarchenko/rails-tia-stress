# frozen_string_literal: true

module WorkloadPaths
  class Path1901
    INDEX = 1901
    MODEL_OFFSETS = [152, 13, 74, 180, 10, 186, 100, 126].freeze
    SALT = 59377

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
