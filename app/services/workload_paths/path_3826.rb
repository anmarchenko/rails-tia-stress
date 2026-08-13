# frozen_string_literal: true

module WorkloadPaths
  class Path3826
    INDEX = 3826
    MODEL_OFFSETS = [20, 181, 25, 28, 102, 69, 114, 155, 55, 167, 115, 143].freeze
    SALT = 53840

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
