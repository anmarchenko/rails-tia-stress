# frozen_string_literal: true

module WorkloadPaths
  class Path1985
    INDEX = 1985
    MODEL_OFFSETS = [170, 184, 142, 83, 88, 97, 18, 54, 121].freeze
    SALT = 49038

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
