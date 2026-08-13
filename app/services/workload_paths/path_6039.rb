# frozen_string_literal: true

module WorkloadPaths
  class Path6039
    INDEX = 6039
    MODEL_OFFSETS = [22, 161, 152, 54, 38, 119, 169, 197, 31, 98].freeze
    SALT = 27091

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
