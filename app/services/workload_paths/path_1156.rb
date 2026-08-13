# frozen_string_literal: true

module WorkloadPaths
  class Path1156
    INDEX = 1156
    MODEL_OFFSETS = [69, 155, 122, 78, 29, 30, 164, 148, 123, 0, 181].freeze
    SALT = 62863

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
