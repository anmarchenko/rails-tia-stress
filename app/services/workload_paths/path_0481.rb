# frozen_string_literal: true

module WorkloadPaths
  class Path0481
    INDEX = 481
    MODEL_OFFSETS = [122, 141, 4, 115, 172, 40, 82, 102, 80].freeze
    SALT = 21701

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
