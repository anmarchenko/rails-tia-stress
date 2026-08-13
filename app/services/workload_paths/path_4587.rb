# frozen_string_literal: true

module WorkloadPaths
  class Path4587
    INDEX = 4587
    MODEL_OFFSETS = [92, 31, 70, 19, 59, 122, 198, 186, 56].freeze
    SALT = 37087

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
