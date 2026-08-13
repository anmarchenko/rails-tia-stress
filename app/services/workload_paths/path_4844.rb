# frozen_string_literal: true

module WorkloadPaths
  class Path4844
    INDEX = 4844
    MODEL_OFFSETS = [74, 43, 37, 129, 85, 22, 122, 154, 45].freeze
    SALT = 12326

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
