# frozen_string_literal: true

module WorkloadPaths
  class Path0169
    INDEX = 169
    MODEL_OFFSETS = [88, 145, 168, 158, 13, 82, 181].freeze
    SALT = 76613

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
