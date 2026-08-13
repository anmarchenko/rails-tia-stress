# frozen_string_literal: true

module WorkloadPaths
  class Path0088
    INDEX = 88
    MODEL_OFFSETS = [17, 157, 197, 128, 132, 104, 34, 19, 92, 87, 159].freeze
    SALT = 51728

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
