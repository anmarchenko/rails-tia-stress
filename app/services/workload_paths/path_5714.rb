# frozen_string_literal: true

module WorkloadPaths
  class Path5714
    INDEX = 5714
    MODEL_OFFSETS = [76, 160, 149, 145, 97, 113, 148, 102, 122, 10, 141].freeze
    SALT = 44998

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
