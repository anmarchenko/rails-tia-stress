# frozen_string_literal: true

module WorkloadPaths
  class Path1616
    INDEX = 1616
    MODEL_OFFSETS = [177, 70, 15, 168, 151, 196, 123, 97].freeze
    SALT = 36039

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
