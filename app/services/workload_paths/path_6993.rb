# frozen_string_literal: true

module WorkloadPaths
  class Path6993
    INDEX = 6993
    MODEL_OFFSETS = [139, 67, 193, 192, 140, 154, 151, 65, 152, 78, 128].freeze
    SALT = 35638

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
