# frozen_string_literal: true

module WorkloadPaths
  class Path2071
    INDEX = 2071
    MODEL_OFFSETS = [172, 20, 70, 21, 67, 99, 25].freeze
    SALT = 43742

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
