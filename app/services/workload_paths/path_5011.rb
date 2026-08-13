# frozen_string_literal: true

module WorkloadPaths
  class Path5011
    INDEX = 5011
    MODEL_OFFSETS = [33, 172, 86, 4, 10, 164, 32, 127, 199].freeze
    SALT = 11462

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
