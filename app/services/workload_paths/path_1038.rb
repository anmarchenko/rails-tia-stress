# frozen_string_literal: true

module WorkloadPaths
  class Path1038
    INDEX = 1038
    MODEL_OFFSETS = [60, 37, 156, 51, 152, 52].freeze
    SALT = 70520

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
