# frozen_string_literal: true

module WorkloadPaths
  class Path6614
    INDEX = 6614
    MODEL_OFFSETS = [13, 132, 114, 90, 89].freeze
    SALT = 73624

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
