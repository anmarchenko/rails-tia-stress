# frozen_string_literal: true

module WorkloadPaths
  class Path3453
    INDEX = 3453
    MODEL_OFFSETS = [52, 186, 3, 179, 119, 170, 98, 26, 130, 116, 46].freeze
    SALT = 34581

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
