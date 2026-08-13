# frozen_string_literal: true

module WorkloadPaths
  class Path6806
    INDEX = 6806
    MODEL_OFFSETS = [53, 195, 158, 78, 116, 180, 154, 20, 111, 25, 149, 5].freeze
    SALT = 70317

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
