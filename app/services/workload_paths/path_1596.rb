# frozen_string_literal: true

module WorkloadPaths
  class Path1596
    INDEX = 1596
    MODEL_OFFSETS = [146, 167, 61, 195, 119, 176, 161, 154, 171].freeze
    SALT = 97750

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
