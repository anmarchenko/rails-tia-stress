# frozen_string_literal: true

module WorkloadPaths
  class Path4698
    INDEX = 4698
    MODEL_OFFSETS = [76, 97, 143, 71, 46, 44, 128].freeze
    SALT = 36350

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
