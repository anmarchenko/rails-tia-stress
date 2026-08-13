# frozen_string_literal: true

module WorkloadPaths
  class Path6688
    INDEX = 6688
    MODEL_OFFSETS = [1, 190, 114, 60, 73, 174, 48, 79, 87, 32, 136].freeze
    SALT = 82620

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
